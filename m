From: "deepankarsharma" <deepankarsharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create compilation database for C/C++ packages
Date: Tue, 22 Jan 2019 02:38:56 +0000
Message-ID: <53832.c456251358@nixpkgs.nixlore.dev>
In-Reply-To: <53832@nixpkgs.nixlore.dev>
References: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832#issuecomment-456251358
X-GitHub-Login: deepankarsharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case I am going after is to have a trivial way to generate a callgraph for all code installed and in use on my machine. For instance when trying to use a QT API in application code, it would be useful for me to see how that API is used on any installed software on my machine (like in KDE for instance). Having the compilation databases available would make it trivial for tags to be generated for system installed packages, and would allow you to easily go to definition / find callers even for headers installed as system packages.
