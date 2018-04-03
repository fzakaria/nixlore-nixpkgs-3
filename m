From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.face_recognition: 1.2.1 -> 1.2.2
Date: Tue, 03 Apr 2018 09:03:17 +0000
Message-ID: <38361.c378180442@nixpkgs.nixlore.dev>
In-Reply-To: <38361@nixpkgs.nixlore.dev>
References: <38361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38361#issuecomment-378180442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should
1. raise an upstream issue about the dlib incompatibility
2. override the dlib version in the face_recognition expression instead of reverting the update
