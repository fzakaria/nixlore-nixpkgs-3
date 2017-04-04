From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: fix the `Using the 'memory' GSettings backend` issue.
Date: Tue, 04 Apr 2017 18:10:11 +0000
Message-ID: <24602.c291585057@nixpkgs.nixlore.dev>
In-Reply-To: <24602@nixpkgs.nixlore.dev>
References: <24602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24602#issuecomment-291585057
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is totally my bad, I just tested again against latest unstable channel and indeed everything works when using `wrapGAppsHook` so no changes are needed. Thank you for catching that and sorry for the noise.
