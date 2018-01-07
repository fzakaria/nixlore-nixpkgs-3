From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gitlab runner 10.3.0
Date: Sun, 07 Jan 2018 14:52:51 +0000
Message-ID: <33571.r87101338@nixpkgs.nixlore.dev>
In-Reply-To: <33571@nixpkgs.nixlore.dev>
References: <33571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33571#pullrequestreview-87101338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
building '/nix/store/waq6f4jk78p1pp03p7lpzj2k5frxzrv9-remove-references-to.drv'...
copying path '/nix/store/z229afq6xfq5ic7x4m0qx0yzdy9aqhn2-parallel-20171022' from 'https://cache.nixos.org'...
building '/nix/store/anwvh6krkjwcvx7nyplrasn9xzbx3mx8-prebuilt-arm.tar.xz.drv'...
building '/nix/store/nw15nfswsx36asmg80kfrbbgv9vfq60y-prebuilt-x86_64.tar.xz.drv'...

trying https://gitlab-runner-downloads.s3.amazonaws.com/v10.3.0/docker/prebuilt-arm.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/0w782kwkhbqiqa6drjyialqmyq886mha-go-bindata-20151023-a0ff256' from 'https://cache.nixos.org'...
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
