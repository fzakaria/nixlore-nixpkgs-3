From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Tue, 02 Jun 2020 18:43:39 +0000
Message-ID: <80956.c637736975@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-637736975
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rgoulter Thanks so much for the help. I was originally getting thrown by how to convert the ```{ lib
, python3
, groff
, less
, fetchurl
}:``` in dhess' code.

Your version installed great. I had some trouble running it, `aws --version` would error about not being able to find `abc`. I switched all of the python stuff to use python3 and it works like a charm now.

Thanks a bundle.
