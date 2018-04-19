From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: procps-ng 3.3.13 source changed?
Date: Thu, 19 Apr 2018 18:38:30 +0000
Message-ID: <39154.c382838803@nixpkgs.nixlore.dev>
In-Reply-To: <39154@nixpkgs.nixlore.dev>
References: <39154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39154#issuecomment-382838803
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromGitLab` is broken, you can just try different (even nonsense) values for the `ref` URL parameter and you will always get an archive for HEAD of master branch. I will dig up the documentation of gitlab on how to fetch archives for specific commits.
