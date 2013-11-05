From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve Python 3 support
Date: Tue, 05 Nov 2013 07:38:29 +0000
Message-ID: <789.c27752451@nixpkgs.nixlore.dev>
In-Reply-To: <789@nixpkgs.nixlore.dev>
References: <789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/789#issuecomment-27752451
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the unittest2 issue, it appears to be searching for the 'unittest2' PyPi project, whereas the Python 3 version is under the 'unittest2py3k' PyPi project. The Python package name for both is still 'unittest2', though. 

Possibly more an issue with mock than with unittest2, as it's not specifying the correct PyPi package name in tests_require when using Python 3?
