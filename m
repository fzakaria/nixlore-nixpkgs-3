From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tinyconfig: fix kernel builder no modules build path
Date: Wed, 23 Dec 2026 13:23:41 +0000
Message-ID: <606403.c7994230786@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403#issuecomment-7994230786
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223132341.hVwP1IblWR-kSZOtNHc0pSXwE_uLHcEuYvcebNZ5lx4@z>

> Are you sure this is the correct fix? The config thing from above is already adding CONFIG_ to each thing.

No, I'm quite unsure, to be specific! However, the quite minimal tinyconfig added in the previous commit does leave `isModular == true`, which to me seems to be obviously wrong.
