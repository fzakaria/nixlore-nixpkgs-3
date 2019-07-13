From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Sat, 13 Jul 2019 15:00:51 +0000
Message-ID: <64536.c511128582@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#issuecomment-511128582
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run the application but I couldn't load any eBooks.

![foliate](https://user-images.githubusercontent.com/382041/61173161-71b8f880-a55d-11e9-9156-81e923c592eb.png)

```
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR Not allowed to load local resource: file:///home/kira/Documents/Outlander%20Series%20by%20Diana%20Gabaldon/EPUB/META-INF/container.xml
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR Not allowed to request resource
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR XMLHttpRequest cannot load file:///home/kira/Documents/Outlander%20Series%20by%20Diana%20Gabaldon/EPUB/META-INF/container.xml due to access control checks.
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR Not allowed to load local resource: file:///home/kira/Documents/Outlander%20Series%20by%20Diana%20Gabaldon/EPUB/META-INF/container.xml
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR Not allowed to request resource
file:///nix/store/3mggjk8rq27s5cha58xgm7gn4fmsy2c1-foliate-1.4.0/share/com.github.johnfactotum.Foliate/assets/epub.js:3435:10: CONSOLE ERROR XMLHttpRequest cannot load file:///home/kira/Documents/Outlander%20Series%20by%20Diana%20Gabaldon/EPUB/META-INF/container.xml due to access control checks.
Error sending IPC message: Broken pipe
```
