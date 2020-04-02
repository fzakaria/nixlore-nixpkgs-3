From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: remove mkl dependency
Date: Thu, 02 Apr 2020 18:45:56 +0000
Message-ID: <84124.c608038180@nixpkgs.nixlore.dev>
In-Reply-To: <84124@nixpkgs.nixlore.dev>
References: <84124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84124#issuecomment-608038180
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re numpy/scipy: They seem to be used in the code, it's just not listed in requirements
which I used when originally packaging.
