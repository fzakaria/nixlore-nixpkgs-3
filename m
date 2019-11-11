From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override libxml2 and libxslt with pythonSupport = false
Date: Mon, 11 Nov 2019 16:55:41 +0000
Message-ID: <73102.c552525095@nixpkgs.nixlore.dev>
In-Reply-To: <73102@nixpkgs.nixlore.dev>
References: <73102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73102#issuecomment-552525095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar do you have any specific reason to disable it by default? Often we enable options and split into multiple outputs to reduce the amount of building that is needed.
