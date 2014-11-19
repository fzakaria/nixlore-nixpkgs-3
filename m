From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Wed, 19 Nov 2014 16:18:46 +0000
Message-ID: <5050.c63666058@nixpkgs.nixlore.dev>
In-Reply-To: <5050@nixpkgs.nixlore.dev>
References: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050#issuecomment-63666058
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vandenoever yes I meant for nixos unstable of course. You are basically using the old fonts.conf generation (with xml:space) with applications using fontconfig 2.11 which does not like xml:space. 

@edolstra in this case the approach of having fonts.conf hardcoded in fontconfig would have worked.
