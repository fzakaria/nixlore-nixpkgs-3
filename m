From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 17:37:52 +0000
Message-ID: <37044.c373461869@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373461869
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukeadams Ugh, I guess Tensorflow + Python 2 + Darwin is not an option then until we figure out how to make Bazel build there. I'm not sure how did it work before...

Anyway, I'll follow @FRidh suggestions and merge after that then, marking it broken for Python 2. Does that sound okay? Python 3 doesn't require any `install_name_tool` steps, right?
