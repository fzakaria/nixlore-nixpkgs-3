From: "LinuxCao" <LinuxCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Sat, 15 Sep 2018 08:59:53 +0000
Message-ID: <37878.c421542631@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-421542631
X-GitHub-Login: LinuxCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open the Source/JavaScriptCore/CMakeLists.txt file
Add the following in line 258:
add_dependencies(LLIntOffsetsExtractor JavaScriptCoreForwardingHeaders)
