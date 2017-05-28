From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 15:28:18 +0000
Message-ID: <26184.c304521911@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304521911
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm  I am not advanced user. I can not exactly answer your questions.

On this command:

nix-env -i tor-browser-bundle-bin

I get this error:

installing ‘tor-browser-bundle-bin-6.5.2’
these derivations will be built:
  /nix/store/3s2jssc491lrb1ha2q7rl3xbbbfdj331-torbrowser.desktop.drv
  /nix/store/lqi229ll1zm8qhzf4fqbv7a64mgzv8b9-tor-browser-linux64-6.5.2_en-US.tar.xz.drv
  /nix/store/wxgx2pn7p0xyjbc4vraaai4mc7m14jad-tor-browser-bundle-bin-6.5.2.drv
building path(s) ‘/nix/store/m8lyspl1y1qh4a7v18j216bhraz9qp1a-tor-browser-linux64-6.5.2_en-US.tar.xz’

trying https://dist.torproject.org/torbrowser/6.5.2/tor-browser-linux64-6.5.2_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) OpenSSL SSL_connect: SSL_ERROR_SYSCALL in connection to dist.torproject.org:443 
error: cannot download tor-browser-linux64-6.5.2_en-US.tar.xz from any mirror
builder for ‘/nix/store/lqi229ll1zm8qhzf4fqbv7a64mgzv8b9-tor-browser-linux64-6.5.2_en-US.tar.xz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/wxgx2pn7p0xyjbc4vraaai4mc7m14jad-tor-browser-bundle-bin-6.5.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wxgx2pn7p0xyjbc4vraaai4mc7m14jad-tor-browser-bundle-bin-6.5.2.drv’ failed

I know, this tor browser links are blocked on my location Turkey. But I remember many other official links available for tor browser.
