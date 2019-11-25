From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Mon, 25 Nov 2019 02:34:21 +0000
Message-ID: <73919.c557963457@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-557963457
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like upstream also doesn't want to use "-g":
https://github.com/protocolbuffers/protobuf/blob/a9f390f44e3d138e1e94fd17046f865517b3b62d/configure.ac#L39-L44
Must be a bug somewhere?
