From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Python libraries in neuron package
Date: Thu, 01 Sep 2016 09:56:26 +0000
Message-ID: <17914.c244032457@nixpkgs.nixlore.dev>
In-Reply-To: <17914@nixpkgs.nixlore.dev>
References: <17914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17914#issuecomment-244032457
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FRidh 

I updated the pull request following your recommendation.

You have now a standard neuron and neuron-mpi modules without python support.
and a pythonPackages.neuron and pythonPackages.neuron-mpi with the python support for every version of python.
