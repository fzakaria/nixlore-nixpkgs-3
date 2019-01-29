From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: init at 2.2.4
Date: Tue, 29 Jan 2019 16:45:41 +0000
Message-ID: <54888.c458614482@nixpkgs.nixlore.dev>
In-Reply-To: <54888@nixpkgs.nixlore.dev>
References: <54888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54888#issuecomment-458614482
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback. I update the package accordingly.

Pybind11 is a header only library, that is distributed to be either used with CMake (or any other C++ build system) or within Python (with setuptool, distutil, pip, etc).

See #53497 for a python example.
