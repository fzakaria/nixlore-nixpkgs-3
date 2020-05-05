From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Tue, 05 May 2020 11:18:50 +0000
Message-ID: <86212.c623995575@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-623995575
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a bisect, and the first version with problem is b5c1cb2e8a934980efa0c47e13da202f01b38f6b , that upgraded mesa from 19.3.3 to 20.0.1
