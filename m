From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sun, 16 Oct 2016 12:45:58 +0000
Message-ID: <18729.c254044918@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254044918
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I just tried to use the unpatched version of geotiff 1.4.2. It seems to correctly compile the install_name, even without your patch. Once your PR https://github.com/NixOS/nixpkgs/pull/19585/commits is accepted, I will submit the geotiff-update to unbreak gdal.
