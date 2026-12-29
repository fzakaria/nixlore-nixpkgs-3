From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapfast: 0.22.1 -> 0.23.0
Date: Tue, 29 Dec 2026 17:09:06 +0000
Message-ID: <608968.c8193409355@nixpkgs.nixlore.dev>
In-Reply-To: <608968@nixpkgs.nixlore.dev>
References: <608968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608968#issuecomment-8193409355
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I suppress the test?

```
> test demo::tour::tests::the_whats_new_tour_reaches_every_feature_through_real_input ... ok
         >
         > failures:
         >
         > ---- downloaded::tests::a_marked_picture_carries_the_mark_and_still_opens stdout ----
         >
         > thread 'downloaded::tests::a_marked_picture_carries_the_mark_and_still_opens' (258995) panicked at src/downloaded.rs:138:18:
         > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
         >
         >
         > failures:
         >     downloaded::tests::a_marked_picture_carries_the_mark_and_still_opens
         >
         > test result: FAILED. 3520 passed; 1 failed; 29 ignored; 0 measured; 0 filtered out; finished in 154.11s
         >
         > error: test failed, to rerun pass `--lib`
         For full logs, run:
           nix log /nix/store/r5s7jlfzy0qn1gfbs75iivy9qifmqzps-zapfast-0.23.0.drv
  1 package failed to build:
  zapfast
  
  got build log for '/nix/store/r5s7jlfzy0qn1gfbs75iivy9qifmqzps-zapfast-0.23.0.drv^*' from 'daemon'
```
