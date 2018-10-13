From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 13 Oct 2018 13:10:01 +0000
Message-ID: <44076.r164462755@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#pullrequestreview-164462755
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get:

```
Archive:  /nix/store/hz99ddmp9v7ka3dm9p4b9cp7yv7wkfxk-org_clojure_test_check-0.10.0-alpha2.jar
  inflating: ./target/META-INF/MANIFEST.MF
   creating: ./target/clojure/test/
   creating: ./target/clojure/test/check/
   creating: ./target/clojure/test/check/random/
   creating: ./target/clojure/test/check/random/longs/
  inflating: ./target/clojure/test/check.cljc
  inflating: ./target/clojure/test/check/results.cljc
  inflating: ./target/clojure/test/check/clojure_test.cljc
  inflating: ./target/clojure/test/check/impl.cljc
  inflating: ./target/clojure/test/check/properties.cljc
  inflating: ./target/clojure/test/check/generators.cljc
  inflating: ./target/clojure/test/check/random.clj
  inflating: ./target/clojure/test/check/random/doubles.cljs
  inflating: ./target/clojure/test/check/random/longs/bit_count_impl.cljs
  inflating: ./target/clojure/test/check/random/longs.cljs
  inflating: ./target/clojure/test/check/random.cljs
  inflating: ./target/clojure/test/check/rose_tree.cljc
   creating: ./target/META-INF/maven/org.clojure/test.check/
  inflating: ./target/META-INF/maven/org.clojure/test.check/pom.xml
  inflating: ./target/META-INF/maven/org.clojure/test.check/pom.properties
java.io.FileInputStream
#'user/write-transit-json
#'user/process-caches
/build/lumo-1.9.0-alpha/scripts/bundle.js:83
  );
  ^

SyntaxError: Unexpected token )
    at createScript (vm.js:56:10)
    at Object.runInThisContext (vm.js:97:10)
    at Module._compile (module.js:549:28)
    at Object.Module._extensions..js (module.js:586:10)
    at Module.load (module.js:494:32)
    at tryModuleLoad (module.js:453:12)
    at Function.Module._load (module.js:445:3)
    at Module.runMain (module.js:611:10)
    at run (bootstrap_node.js:387:7)
    at startup (bootstrap_node.js:153:9)
builder for '/nix/store/34mkwq4m76nqaavnxx21z258zh5qn9r3-lumo-1.9.0-alpha.drv' failed with exit code 1
error: build of '/nix/store/34mkwq4m76nqaavnxx21z258zh5qn9r3-lumo-1.9.0-alpha.drv' failed
```
