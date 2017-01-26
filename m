From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: CodeChecker
Date: Thu, 26 Jan 2017 23:53:41 +0000
Message-ID: <22186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22186
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CodeChecker is a static analysis tool which depends on build system support. From the readme:

CodeChecker is a static analysis infrastructure built on the LLVM/Clang Static Analyzer toolchain, replacing scan-build in a Linux or macOS (OS X) development environment.

CodeChecker web interface for viewing discovered code defects

Main features

Support for multiple analyzers, currently Clang Static Analyzer and Clang-Tidy
Store results of multiple large-scale analysis runs efficiently, either in a PostgreSQL or SQLite database
Web application for viewing discovered code defects with a streamlined, easy experience
Filterable (defect checker name, severity, source paths, ...) and comparable (calculates difference between two analyses of the project, showing which bugs have been fixed and which are newly introduced) result viewing
Subsequent analysis runs only check and update results for modified files without analysing the entire project (depends on build toolchain support!)
Suppression of known false positive results, either in configuration file or via annotation in source code, along with exclusion of entire source paths from analysis
quickcheck mode shows analysis results on standard output
Easily implementable Thrift-based server-client communication used for storing and querying of discovered defects
Support for multiple bug visualisation frontends, such as the web application, a command-line tool and an Eclipse plugin

https://github.com/Ericsson/CodeChecker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22186
