From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: make mumble vm test more robust
Date: Tue, 13 Sep 2016 17:41:26 +0000
Message-ID: <18565.c246762455@nixpkgs.nixlore.dev>
In-Reply-To: <18565@nixpkgs.nixlore.dev>
References: <18565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18565#issuecomment-246762455
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar yes, the test passes for me locally but it previously had a lot of room for timing issues. This new version should hopefully just check and retry instead of hoping that whatever it did worked.
