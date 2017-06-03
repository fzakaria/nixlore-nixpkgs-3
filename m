From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrades Airwave to version 367
Date: Sat, 03 Jun 2017 17:45:53 +0000
Message-ID: <26282.c305990506@nixpkgs.nixlore.dev>
In-Reply-To: <26282@nixpkgs.nixlore.dev>
References: <26282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26282#issuecomment-305990506
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not built on my system:

```
-- The C compiler identification is GNU 5.4.0  
-- The CXX compiler identification is GNU 5.4.0                                                
-- Check for working C compiler: /nix/store/ab0kcjkbmpkb7ywasw91q80ndly26pdw-gcc-wrapper-5.4.0/bin/gcc                                                                                         
-- Check for working C compiler: /nix/store/ab0kcjkbmpkb7ywasw91q80ndly26pdw-gcc-wrapper-5.4.0/bin/gcc -- works                                                                                
-- Detecting C compiler ABI info               
-- Detecting C compiler ABI info - done        
-- Detecting C compile features                
-- Detecting C compile features - done         
-- Check for working CXX compiler: /nix/store/ab0kcjkbmpkb7ywasw91q80ndly26pdw-gcc-wrapper-5.4.0/bin/g++                                                                                       
-- Check for working CXX compiler: /nix/store/ab0kcjkbmpkb7ywasw91q80ndly26pdw-gcc-wrapper-5.4.0/bin/g++ -- works                                                                              
-- Detecting CXX compiler ABI info             
-- Detecting CXX compiler ABI info - done      
-- Detecting CXX compile features              
-- Detecting CXX compile features - done       
-- VSTSDK_PATH is set to /nix/store/9s8hlss2msamjq9lcg9lnabg85yhj9jq-vstsdk367_03_03_2017_build_352                                                                                            
CMake Error at CMakeLists.txt:65 (message):    
  VST SDK is not found.  You should set the VSTSDK_PATH variable to the                        
  directory, where your copy of the VST SDK is located.                                        


-- Configuring incomplete, errors occurred!    
See also "/build/airwave-1.3.3-src/build/CMakeFiles/CMakeOutput.log".
```
