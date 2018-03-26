From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: 0.91 -> 1.0
Date: Mon, 26 Mar 2018 08:23:47 +0000
Message-ID: <36761.c376085055@nixpkgs.nixlore.dev>
In-Reply-To: <36761@nixpkgs.nixlore.dev>
References: <36761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36761#issuecomment-376085055
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. Debugging it would require patching the `CMakeLists.txt` to not send output of the `custom_swig` build step to `/dev/null`. Unfortunately I won't have access to a machine where I could reasonably debug this in a long time.
