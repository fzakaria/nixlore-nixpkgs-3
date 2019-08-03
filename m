From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fractal panics at runtime
Date: Sat, 03 Aug 2019 13:26:38 +0000
Message-ID: <65843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65843
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[cole@xeep:~]$ fractal
thread 'main' panicked at 'libgtk-3 was configured with `--enable-debug=no`. See https://github.com/gtk-rs/gtk/issues/270 for details', /build/fractal-4.0.0-vendor/gtk/src/rt.rs:137:13
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65843
