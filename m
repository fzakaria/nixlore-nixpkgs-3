From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch from setuptools to distribute
Date: Mon, 21 Jan 2013 11:24:38 +0000
Message-ID: <273.c12493748@nixpkgs.nixlore.dev>
In-Reply-To: <273@nixpkgs.nixlore.dev>
References: <273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273#issuecomment-12493748
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reasoning:
- last setuptools release is older than 2 years: http://pypi.python.org/pypi/setuptools
- distribute is actively maintained and a drop-in replacedment for setuptools: http://packages.python.org/distribute/
- distribute works with python3 and builds for us the next step towards pythonPackages32
