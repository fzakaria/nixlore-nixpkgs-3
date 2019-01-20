From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong license tag for pyaxmlparser
Date: Sun, 20 Jan 2019 15:03:51 +0000
Message-ID: <54338.c455873732@nixpkgs.nixlore.dev>
In-Reply-To: <54338@nixpkgs.nixlore.dev>
References: <54338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54338#issuecomment-455873732
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I originally looked at https://github.com/appknox/pyaxmlparser/blob/master/LICENSE and https://pypi.org/project/pyaxmlparser/
> 
> I didn't know about the issue with the sourcefiles, but as the entire package is published as MIT, can we somehow pass both licenses to `meta.licenses`?

The upstream project didn't correctly identify the licenses used, so I filed an issue there as well.
