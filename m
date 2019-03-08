From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Fri, 08 Mar 2019 18:56:55 +0000
Message-ID: <56050.rc263890420@nixpkgs.nixlore.dev>
In-Reply-To: <56050.rc263214424@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.rc263214424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r263890420
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-qt/examplepath.patch b/pkgs/applications/audio/csound/csound-qt/examplepath.patch
> @@ -0,0 +1,41 @@
> [...]
> +--- a/src/qutecsound.cpp
> ++++ b/src/qutecsound.cpp
> +@@ -2385,7 +2385,7 @@ void CsoundQt::handleTableSyntax(QString syntax)
> + }
> + 
> + void CsoundQt::openManualExample(QString fileName)
> +-{    
> ++{

I'll remove
