From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 14:17:54 +0000
Message-ID: <21437.c269331727@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269331727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with nose you can set the env var `NOSE_EXCLUDE` to disable dists, so passing e.g. `NOSE_EXCLUDE="test_parallel";` should be sufficient.
