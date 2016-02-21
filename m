From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy fails to build on newer CPUs (due to current openblas 0.2.14 dependency)
Date: Sun, 21 Feb 2016 14:13:33 +0000
Message-ID: <13163.c186828705@nixpkgs.nixlore.dev>
In-Reply-To: <13163@nixpkgs.nixlore.dev>
References: <13163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13163#issuecomment-186828705
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I just built numpy with openblas 0.2.15 and did `python -c "import numpy"`. Nothing more. (numpy is just being pulled in as a dependency on my system, I don't really have any specific use for it at the moment.)

If upstream makes a new release in a week, I can wait for that.
