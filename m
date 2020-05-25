From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: zip-3.0: 1 advisory
Date: Mon, 25 May 2020 17:16:34 +0000
Message-ID: <88417.c633657954@nixpkgs.nixlore.dev>
In-Reply-To: <88417@nixpkgs.nixlore.dev>
References: <88417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88417#issuecomment-633657954
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus @puzzlewolf We've been at this point with other CVEs. Should we introduce a `meta.securityWhitelist = [ "CVE-2018-13410" ]`? This would also help with proper documentation of the reasons for whitelisting.
