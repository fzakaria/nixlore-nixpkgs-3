From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Wed, 11 Sep 2019 20:09:31 +0000
Message-ID: <55945.c530545102@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-530545102
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something similar to @joepie91, similarly pulled in by `system-config-printer`.
```
builder for '/nix/store/f3k2kb2mwxw2i29i5rxhcil4zfly8yb2-python3.7-pycurl-7.43.0.3.drv' failed with exit code 1; last 10 log lines:
  test_post_single_field passed 1 out of the required 1 times. Success!
  test_post_tuple_of_lists_of_tuples passed 1 out of the required 1 times. Success!
  test_post_tuple_of_tuple_of_lists passed 1 out of the required 1 times. Success!
  test_post_tuple_of_tuples_of_tuples passed 1 out of the required 1 times. Success!
  test_post_unicode_buffer passed 1 out of the required 1 times. Success!
  test_post_with_null_byte passed 1 out of the required 1 times. Success!
  
  ===End Flaky Test Report===
  ===== 4 failed, 378 passed, 9 skipped, 9 deselected, 8 warnings in 58.52s ======
  part1part2
```
