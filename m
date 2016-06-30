From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-joblib-0.9.4 test fails on darwin
Date: Thu, 30 Jun 2016 07:46:36 +0000
Message-ID: <16611.c229585518@nixpkgs.nixlore.dev>
In-Reply-To: <16611@nixpkgs.nixlore.dev>
References: <16611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16611#issuecomment-229585518
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in https://github.com/NixOS/nixpkgs/issues/14692 you're not supposed to install Python libraries like that.

Even so, the error is still a bug. Unfortunately I'm not using OSX myself so I can't be much of help I'm afraid. I do know there are issues with multiprocessing on OSX with Apple vecLib / Accelerate.
