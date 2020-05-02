From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Sat, 02 May 2020 17:32:19 +0000
Message-ID: <86601.c622988031@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-622988031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What emoji font and what app are you using? At least fonts with embedded PNG (`noto-fonts-emoji`, `twitter-color-emoji` and `joypixels` (non-free)) should work with Pango (GTK) based apps:

![image](https://user-images.githubusercontent.com/705123/80870444-bf4a5180-8ca6-11ea-84e6-eeb0e25cd1a0.png)

Firefox supports SVG in OT type fonts (`twemoji-color-font`, `emojione` (unmaintained))).

More about font formats: https://www.colorfonts.wtf/#section4
