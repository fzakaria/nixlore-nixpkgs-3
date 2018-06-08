From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:48:33 +0000
Message-ID: <41465.c395900409@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-395900409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=ab553d17-01e6-4eb6-8b7a-4b17f9c1a76c)

Attempted: haproxy

Partial log (click to expand)
```
        install -m 644 doc/$x.txt "/nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/doc to /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/share/doc
gzipping man pages under /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/share/man/
strip is /nix/store/wpnjl52wixb6jln26c9n3mfwq63pv8g4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9
moving /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/sbin/* to /nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9/bin
/nix/store/mawzczz308p8mgs0yk8im0hzy25rv2sz-haproxy-1.8.9
```
