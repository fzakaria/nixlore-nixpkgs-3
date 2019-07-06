From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot import opencv python module
Date: Sat, 06 Jul 2019 15:42:14 +0000
Message-ID: <64363.c508935304@nixpkgs.nixlore.dev>
In-Reply-To: <64363@nixpkgs.nixlore.dev>
References: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363#issuecomment-508935304
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying to essentially use opencv version 2.4.8 ? It's from 2017 right? https://opencv.org/opencv-2-4-8/

As for opencv _stable_ (4.1.0) , it's python interface seems to support python 3.7, see https://pypi.org/project/opencv-python/ .
