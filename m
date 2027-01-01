From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shogihome: 1.30.0 -> 1.31.0, fix commandLineArgs
Date: Fri, 01 Jan 2027 13:33:50 +0000
Message-ID: <610128.r6583620363@nixpkgs.nixlore.dev>
In-Reply-To: <610128@nixpkgs.nixlore.dev>
References: <610128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610128#pullrequestreview-6583620363
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't notice that `escapeShellArgs` was wrong for `commandLineArgs`!

The behavior and changes look good to me. 👍

https://github.com/user-attachments/assets/32bc7e38-48b7-4b98-8fe0-a8ca9b8c4e20 (I lost even with the 6-piece handicap... 😅 )

https://github.com/user-attachments/assets/65b59038-389e-488d-846a-1b000bc28b12

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610128`
Commit: `283c0b38c6f9fcb088a333dbb1a28e0c612a8db9`

---
### `x86_64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- shogihome

---

`x86_64-linux tree`
#### `shogihome-x86_64-linux`
```text
.
├── bin/
│   └── shogihome
└── share/
    ├── applications/
    │   └── shogihome.desktop
    ├── icons/
    │   └── hicolor/
    │       └── scalable/
    │           └── apps/
    │               └── shogihome.svg
    └── lib/
        └── shogihome/
            ├── locales/
            │   ├── en-US.pak
            │   └── ja.pak
            ├── resources/
            │   ├── app.asar
            │   ├── default_app.asar
            │   └── licenses/
            │       ├── rust-standard-library.html
            │       ├── third-party-licenses/
            │       │   ├── 0.txt
            │       │   ├── 1.txt
            │       │   ├── 10.txt
            │       │   ├── 100.txt
            │       │   ├── 101.txt
            │       │   ├── 102.txt
            │       │   ├── 103.txt
            │       │   ├── 104.txt
            │       │   ├── 105.txt
            │       │   ├── 106.txt
            │       │   ├── 107.txt
            │       │   ├── 108.txt
            │       │   ├── 109.txt
            │       │   ├── 11.txt
            │       │   ├── 110.txt
            │       │   ├── 111.txt
            │       │   ├── 112.txt
            │       │   ├── 113.txt
            │       │   ├── 114.txt
            │       │   ├── 115.txt
            │       │   ├── 116.txt
            │       │   ├── 117.txt
            │       │   ├── 118.txt
            │       │   ├── 119.txt
            │       │   ├── 12.txt
            │       │   ├── 120.txt
            │       │   ├── 121.txt
            │       │   ├── 122.txt
            │       │   ├── 123.txt
            │       │   ├── 124.txt
            │       │   ├── 125.txt
            │       │   ├── 126.txt
            │       │   ├── 127.txt
            │       │   ├── 128.txt
            │       │   ├── 129.txt
            │       │   ├── 13.txt
            │       │   ├── 14.txt
            │       │   ├── 15.txt
            │       │   ├── 16.txt
            │       │   ├── 17.txt
            │       │   ├── 18.txt
            │       │   ├── 19.txt
            │       │   ├── 2.txt
            │       │   ├── 20.txt
            │       │   ├── 21.txt
            │       │   ├── 22.txt
            │       │   ├── 23.txt
            │       │   ├── 24.txt
            │       │   ├── 25.txt
            │       │   ├── 26.txt
            │       │   ├── 27.txt
            │       │   ├── 28.txt
            │       │   ├── 29.txt
            │       │   ├── 3.txt
            │       │   ├── 30.txt
            │       │   ├── 31.txt
            │       │   ├── 32.txt
            │       │   ├── 33.txt
            │       │   ├── 34.txt
            │       │   ├── 35.txt
            │       │   ├── 36.txt
            │       │   ├── 37.txt
            │       │   ├── 38.txt
            │       │   ├── 39.txt
            │       │   ├── 4.txt
            │       │   ├── 40.txt
            │       │   ├── 41.txt
            │       │   ├── 42.txt
            │       │   ├── 43.txt
            │       │   ├── 44.txt
            │       │   ├── 45.txt
            │       │   ├── 46.txt
            │       │   ├── 47.txt
            │       │   ├── 48.txt
            │       │   ├── 49.txt
            │       │   ├── 5.txt
            │       │   ├── 50.txt
            │       │   ├── 51.txt
            │       │   ├── 52.txt
            │       │   ├── 53.txt
            │       │   ├── 54.txt
            │       │   ├── 55.txt
            │       │   ├── 56.txt
            │       │   ├── 57.txt
            │       │   ├── 58.txt
            │       │   ├── 59.txt
            │       │   ├── 6.txt
            │       │   ├── 60.txt
            │       │   ├── 61.txt
            │       │   ├── 62.txt
            │       │   ├── 63.txt
            │       │   ├── 64.txt
            │       │   ├── 65.txt
            │       │   ├── 66.txt
            │       │   ├── 67.txt
            │       │   ├── 68.txt
            │       │   ├── 69.txt
            │       │   ├── 7.txt
            │       │   ├── 70.txt
            │       │   ├── 71.txt
            │       │   ├── 72.txt
            │       │   ├── 73.txt
            │       │   ├── 74.txt
            │       │   ├── 75.txt
            │       │   ├── 76.txt
            │       │   ├── 77.txt
            │       │   ├── 78.txt
            │       │   ├── 79.txt
            │       │   ├── 8.txt
            │       │   ├── 80.txt
            │       │   ├── 81.txt
            │       │   ├── 82.txt
            │       │   ├── 83.txt
            │       │   ├── 84.txt
            │       │   ├── 85.txt
            │       │   ├── 86.txt
            │       │   ├── 87.txt
            │       │   ├── 88.txt
            │       │   ├── 89.txt
            │       │   ├── 9.txt
            │       │   ├── 90.txt
            │       │   ├── 91.txt
            │       │   ├── 92.txt
            │       │   ├── 93.txt
            │       │   ├── 94.txt
            │       │   ├── 95.txt
            │       │   ├── 96.txt
            │       │   ├── 97.txt
            │       │   ├── 98.txt
            │       │   └── 99.txt
            │       └── third-party-licenses.html
            └── resources.pak
```
[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/53141963459) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
