From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joblib: Fix tests in python3.5
Date: Fri, 03 Feb 2017 13:23:33 +0000
Message-ID: <22402.c277245518@nixpkgs.nixlore.dev>
In-Reply-To: <22402@nixpkgs.nixlore.dev>
References: <22402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22402#issuecomment-277245518
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a comment in the code explaining why you remove this test. Otherwise its kind of hard for someone to find out why the test was disabled.

You might want to use `NOSE_EXCLUDE` to disable the test.
http://nose.readthedocs.io/en/latest/usage.html#cmdoption-e
