From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost 1.55: Add Boost.MPI (optional)
Date: Mon, 03 Nov 2014 09:26:00 +0000
Message-ID: <4800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4800
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Boost.MPI](http://www.boost.org/doc/libs/1_55_0/doc/html/mpi.html) is a C++ interface library to the message passing interface (MPI) standard.

Please note: I do not consider this ready for merge, yet. I'm pretty sure, that this doesn't work correctly with cross-builds, and I'm not so sure if it really is the right way to add the boost.mpi library. However, since this is a fairly complex package, I was hoping for a discussion on how to do this right instead of blindly poking into it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4800
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
