From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloud-utils: depends on sed being available as gnused
Date: Wed, 01 Nov 2017 20:28:56 +0000
Message-ID: <15736.c341232347@nixpkgs.nixlore.dev>
In-Reply-To: <15736@nixpkgs.nixlore.dev>
References: <15736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15736#issuecomment-341232347
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`growpart` from the `cloud-utils` package uses `sed` not `gnused`, which is added to the PATH in the wrapper.
