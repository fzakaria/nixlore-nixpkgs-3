From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mygui: add withOgre argument
Date: Tue, 12 Apr 2016 00:21:28 +0000
Message-ID: <14593.c208636373@nixpkgs.nixlore.dev>
In-Reply-To: <14593@nixpkgs.nixlore.dev>
References: <14593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14593#issuecomment-208636373
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MyGUI/mygui/blob/master/CMakeLists.txt#L107 has the description of the cmake flags, including a default false for installing demos and tools. Maybe that's why you say demos are built but not installed? 

Also, I don't understand, is this or stuntrally (the other package) that is broken right now?
