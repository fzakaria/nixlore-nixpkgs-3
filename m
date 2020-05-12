From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 12 May 2020 18:34:44 +0000
Message-ID: <87638.c627518807@nixpkgs.nixlore.dev>
In-Reply-To: <87638@nixpkgs.nixlore.dev>
References: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638#issuecomment-627518807
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I think I will just disable the pyarrow support as per upstream
https://github.com/scikit-hep/awkward-array/commit/220bd8df4b59ccdda8daab46643c34d802c3c9d5
Note that `pythonPackages.awkward` is to be EOL and superseded by `pythonPackages.awkward1` sometime in the future.
