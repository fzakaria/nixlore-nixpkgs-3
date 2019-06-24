From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Mon, 24 Jun 2019 20:28:32 +0000
Message-ID: <63532.c505167590@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-505167590
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation ran

```
//examples/cpp:hello-success_test                                        PASSED in 0.0s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.2s
```

I guess this is enough coverage to see at a quick glimpse if anything is utterly broken.

We can probably add more tests in a later PR, nothing that should block this bump, given it also fixes the bazel build currently being entirely broken.
