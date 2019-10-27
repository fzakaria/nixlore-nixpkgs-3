From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service request: Signal DBus Service
Date: Sun, 27 Oct 2019 00:31:32 +0000
Message-ID: <62102.c546651214@nixpkgs.nixlore.dev>
In-Reply-To: <62102@nixpkgs.nixlore.dev>
References: <62102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62102#issuecomment-546651214
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `sudo ln -s /nix/store/c764v07frma64dnnwjniax7jmp0y54hb-libmatthew-java-0.8/lib/jni/libunix-java.so /usr/lib64/libunix-java.so` as per [this page](https://github.com/AsamK/signal-cli/wiki/Setup-on-fedora-26-with-dbus) but it didn't help.

Is there a way I can run the `signal-cli` executable where I add the nix path to the `-Djava.library.path`?
