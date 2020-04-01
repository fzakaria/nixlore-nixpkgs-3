From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giant options.xml.drv file in 20.03
Date: Wed, 01 Apr 2020 23:35:49 +0000
Message-ID: <83863.c607541008@nixpkgs.nixlore.dev>
In-Reply-To: <83863@nixpkgs.nixlore.dev>
References: <83863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83863#issuecomment-607541008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 513cec9b81a7c87682eb42af651798298f3f0311 and cab6b019b17881f42f618dcc9fce9341f1a6df81, backported to 20.03 in 9412ae37b08883d6a9d80ffafa8c6cde0a168726. Verified that jobsets now evaluate.
