From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl_16_1_2: Adopt upstream error handling patch
Date: Mon, 23 Apr 2018 22:45:47 +0000
Message-ID: <39380.c383746504@nixpkgs.nixlore.dev>
In-Reply-To: <39380@nixpkgs.nixlore.dev>
References: <39380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39380#issuecomment-383746504
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right. Well the current sage doesn't depend on this and the new version might build within the timeslot. Its tests will probably time out though, but not by a lot (its split in `sagelib` and `sage`, where `sage` just glues everything together and runs the testsuite).
