From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-authentication-service: 1.30.0 -> 1.31.0
Date: Tue, 15 Dec 2026 10:25:27 +0000
Message-ID: <601653.c7731633981@nixpkgs.nixlore.dev>
In-Reply-To: <601653@nixpkgs.nixlore.dev>
References: <601653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601653#issuecomment-7731633981
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error[E0658]: use of unstable library feature `result_option_map_or_default`
   --> crates/spa/src/vite.rs:132:14
    |
132 |             .map_or_default(|i| format!(r#" integrity="{i}""#))
    |              ^^^^^^^^^^^^^^
    |
    = note: see issue #138099 <https://github.com/rust-lang/rust/issues/138099> for more information
```
