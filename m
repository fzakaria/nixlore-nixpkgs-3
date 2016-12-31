From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.html5lib: revert the update
Date: Sat, 31 Dec 2016 12:16:30 +0000
Message-ID: <21544.c269862569@nixpkgs.nixlore.dev>
In-Reply-To: <21544@nixpkgs.nixlore.dev>
References: <21544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21544#issuecomment-269862569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far each each issue has been solved with using an older version of html5lib. This is fine along as it is only applications that use this version. As soon as a Python library needs an older version we'll run into trouble (e.g. bleach).
