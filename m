From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (master)
Date: Mon, 01 Jul 2019 12:06:44 +0000
Message-ID: <47121.c507237137@nixpkgs.nixlore.dev>
In-Reply-To: <47121@nixpkgs.nixlore.dev>
References: <47121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47121#issuecomment-507237137
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most unchecked vulns had already been fixed in the mean time, I just backported the openjpeg fix to master.

CVE-2018-13410, the last non-fixed one, is disputed with what looks like a real argument: it's an off-by-one that can be triggered only when using an option that allows arbitrary code execution. As this is the last one of this report, I'm going to close this issue. Thank you all! :)
