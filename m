From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit-tmpdir hook: use abspath matching on RPATH entries
Date: Sun, 02 Dec 2018 10:43:34 +0000
Message-ID: <51317.c443497808@nixpkgs.nixlore.dev>
In-Reply-To: <51317@nixpkgs.nixlore.dev>
References: <51317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51317#issuecomment-443497808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien: Good idea! I replaced sed with printf for performance (now negligeble) and force-pushed.
