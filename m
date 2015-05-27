From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Simple EC2 user-data VM test
Date: Wed, 27 May 2015 06:15:19 +0000
Message-ID: <8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8013
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first pass at creating a VM test (which will soon become a handful of VM tests once I incorporate this with [my other userdata work](https://github.com/NixOS/nixpkgs/pull/7370)). It's not terrible but not quite in a mergeable state. I'm looking for feedback on the approach and hints for how to do it better.

cc @edolstra @rbvermaa @cstrahan 

I'll add comments on individual files to explain why I'm doing things.

Once I get the basics ironed out in this test (shouldn't take long I hope!), I plan to make a separate PR for #7370 that not only adds the functionality but adds tests to here that ensure that the new user-data format works properly while not breaking the current user-data format.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8013
base-commit: bb3db4e6534d26b0be2d3ef8113e8b34463a80d0
