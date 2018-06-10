From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Sun, 10 Jun 2018 18:48:50 +0000
Message-ID: <40834.c396072021@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-396072021
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright @hrdinka  here's what I'm observing now.

When I start PCSX2 the following windows opens
![screenshot_20180610_204410](https://user-images.githubusercontent.com/31535155/41205197-10900bae-6cef-11e8-81ae-610a92fc70f1.png)

The path `/nix/store/92...` does not exist.

Afterwards it tells me that it might not function properly due to plugins missing and offers me to open the plugin menu, which looks as follows:

![image](https://user-images.githubusercontent.com/31535155/41205205-37e7fcd4-6cef-11e8-8c2e-0691e8bac4a6.png)

i can open a dialog by clicking on "Configure" next to the GS plugin entry.

Also the plugin folder at the bottom of that window does exist:
<pre>
ls /nix/store/lbg10g9bf5i1rygn5varlkbkvvwjwm81-pcsx2-1.4.0/lib/pcsx2
libCDVDnull.so        libFWnull-0.7.0.so  libonepad-1.1.0.so  libUSBnull-0.7.0.so
libdev9null-0.5.0.so  libGSdx-1.0.0.so    libspu2x-2.0.0.so</pre>
