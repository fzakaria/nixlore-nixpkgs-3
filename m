From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 19:31:41 +0000
Message-ID: <61253.c606828837@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606828837
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, this is a library though not an application, so what's the solution here?
My understanding then is that we can't have python packages with differring settings, so we have to enable FFMPEG in OpenCV globally - or at least for the python package set? or does buildPythonApplication make this work somehow magically and let you use it as a library?
