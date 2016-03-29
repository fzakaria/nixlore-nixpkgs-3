From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather: fix file locations, add python dependency
Date: Tue, 29 Mar 2016 13:14:56 +0000
Message-ID: <14292.c202887042@nixpkgs.nixlore.dev>
In-Reply-To: <14292@nixpkgs.nixlore.dev>
References: <14292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14292#issuecomment-202887042
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `pythonPackage` would bring an unneeded additional dependency on `distutils`.
