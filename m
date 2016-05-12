From: "thedebugger" <thedebugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update datadog to 5.7.4
Date: Thu, 12 May 2016 17:41:03 +0000
Message-ID: <15400.c218831365@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400#issuecomment-218831365
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for the feedback. i'll change the github repo to pyvi. Re: dd-agent mkDerivation, it was like that before; not sure why chose it over pythonPackage. I can try to refactor it and see if that works.
