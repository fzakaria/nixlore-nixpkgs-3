From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eradicate: init at 0.2.1
Date: Fri, 05 Oct 2018 13:57:39 +0000
Message-ID: <47894.c427375042@nixpkgs.nixlore.dev>
In-Reply-To: <47894@nixpkgs.nixlore.dev>
References: <47894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47894#issuecomment-427375042
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to run `python test_eradicate.py` but the file is not available during `checkPhase` as its not packaged by distutils, any idea how I can run the test?
