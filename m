From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 16:20:14 +0000
Message-ID: <18978.c249619513@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249619513
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what are the files in the gazebo package? There should be at least a cmake file (gazebo.cmake)
and a library (libgazebo.so...). The last thing is missing or your current build failed to find it.
The content of the cmake file would be interesting in this case.
