From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teensyduino: "processing/app/Base.class" wrong size, unsupported Arduino version. Does not match Arduino 1.8.2
Date: Sat, 06 Jan 2018 20:17:03 +0000
Message-ID: <33147.c355773030@nixpkgs.nixlore.dev>
In-Reply-To: <33147@nixpkgs.nixlore.dev>
References: <33147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33147#issuecomment-355773030
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just submitted #33535 to update `arduino` to 1.8.5 and `teensyduino` to 1.4.0. `teensyduino` still fails to build with `8u152`, and works with `8u144`.
