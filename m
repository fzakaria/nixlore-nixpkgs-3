From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 23:03:47 +0000
Message-ID: <41902.c396761732@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396761732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=80bae231-79a8-43c2-b0f2-ef1ddb56720f)

Attempted: SDL2

Partial log (click to expand)
```
  /nix/store/7g3i0bw0yhzk5wvh20pk1h5f683dfv45-libpulseaudio-11.1.drv
  /nix/store/a7babb9b7pxihvfkrc91fzw2kjz9a74x-cmake-3.11.2.drv
  /nix/store/b8hkg3r2800wdd4vaf1n3jbv8j08mglp-llvm-6.0.0.drv
  /nix/store/f3bld9ni5wjycmpp275wl5siyiabky07-mesa-noglu-18.0.3.drv
  /nix/store/cn8rfsjhi0g04hjm9zq8zf240hjp9djw-libGL-1.0.0.drv
  /nix/store/s96ip415v2d76gxl84a2glvbkzmdzsar-doxygen-1.8.14.drv
  /nix/store/j00661r81lzz3vjcj5bqz63bw0dkd6q2-libxkbcommon-0.8.0.drv
  /nix/store/fass86451534y671n5hvh0rjcig6cl21-SDL2-2.0.8.drv
waiting for locks or build slots...
/nix/store/0vx7gcd8wbf3fb5m1gbxaxns28hm5gz5-SDL2-2.0.8
```
