From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong license tag for pyaxmlparser
Date: Sun, 20 Jan 2019 10:39:22 +0000
Message-ID: <54338.c455855011@nixpkgs.nixlore.dev>
In-Reply-To: <54338@nixpkgs.nixlore.dev>
References: <54338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54338#issuecomment-455855011
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally looked at https://github.com/appknox/pyaxmlparser/blob/master/LICENSE and https://pypi.org/project/pyaxmlparser/

I didn't know about the issue with the sourcefiles, but as the entire package is published as MIT, can we somehow pass both licenses to `meta.licenses`?
