From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: wrap with atomicparsley
Date: Mon, 29 Aug 2016 00:27:46 +0000
Message-ID: <18066.c243009351@nixpkgs.nixlore.dev>
In-Reply-To: <18066@nixpkgs.nixlore.dev>
References: <18066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18066#issuecomment-243009351
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Apparently some person thought it was funny to pass `null` into the module. I changed the module to boolean flags.
- [x] tested `youtube-dl` and `youtube-dl-light` by looking at the wrappers and trying a download
