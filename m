From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Thu, 19 Nov 2015 13:43:33 +0000
Message-ID: <11086.c158059931@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-158059931
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only 40 failing.  Nice work!
- scikitlearn and librosa are due to #10983 
- inginious has network issues, so unrelated
- h5py fails because hdf5 seems to be broken
- spyder uses distutils and is in the process of supporting setuptools.
