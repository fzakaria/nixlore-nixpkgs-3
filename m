From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Thu, 06 Jun 2019 18:34:56 +0000
Message-ID: <61348.c499615208@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-499615208
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deadloko I tried to build it but got invalid checksum errors for patches, which is a bad sign:

```
hash mismatch in fixed-output derivation '/nix/store/6az7n3nyaz6nks71a7z0jhv9mld8lj10-clangtidyclazyrunner.cpp?id=53c407bc0c87e0b65b537bf26836ddd8e00ead82':
  wanted: sha256:1nqpwc6b421rvwv64wbpfaykv7fxrn9r1qrw1xf6cl5hqhnw7y93
  got:    sha256:1rl0rc2l297lpfhhawvkkmj77zb081hhp0bbi7nnykf3q9ch0clh
```

Can you try redownloading them? I think there was a better way than collecting garbage and building it again recently but not sure.
