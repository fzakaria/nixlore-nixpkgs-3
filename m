From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restya-board: Restya board config fix
Date: Thu, 05 Dec 2019 17:01:53 +0000
Message-ID: <74763.c562219737@nixpkgs.nixlore.dev>
In-Reply-To: <74763@nixpkgs.nixlore.dev>
References: <74763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74763#issuecomment-562219737
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the risks for failures and if upstream expects the migration to be an admin action, I'm ✔️ on not doing it automatically through the service module.
Provided we have a clear message about it in the release notes.
